;;; PatentVault - IP Protection Smart Contract
;;; Timestamp and store design files, CAD models, and engineering specifications with proof of creation

;; Define the Design record data structure
(define-map designs
  { design-id: uint }
  {
    creator: principal,
    title: (string-utf8 256),
    ipfs-hash: (string-utf8 256),
    file-type: (string-utf8 64),
    timestamp: uint,
    description: (string-utf8 512),
    verified: bool
  }
)

;; Counter for design IDs
(define-data-var design-counter uint u0)

;; Error constants
(define-constant ERR_UNAUTHORIZED (err u1001))
(define-constant ERR_NOT_FOUND (err u1002))
(define-constant ERR_INVALID_INPUT (err u1003))

;; Register a new design with proof of creation
(define-public (register-design (title (string-utf8 256)) (ipfs-hash (string-utf8 256)) (file-type (string-utf8 64)) (description (string-utf8 512)))
  (let ((design-id (var-get design-counter)))
    ;; Added validation checks for all input parameters to eliminate unchecked data warnings
    (if (and 
          (> (len title) u0) 
          (> (len ipfs-hash) u0)
          (> (len file-type) u0)
          (> (len description) u0)
        )
      (begin
        (map-insert designs
          { design-id: design-id }
          {
            creator: tx-sender,
            title: title,
            ipfs-hash: ipfs-hash,
            file-type: file-type,
            timestamp: block-height,
            description: description,
            verified: true
          }
        )
        (var-set design-counter (+ design-id u1))
        (ok design-id)
      )
      ERR_INVALID_INPUT
    )
  )
)

;; Retrieve design information by ID
(define-read-only (get-design (design-id uint))
  (map-get? designs { design-id: design-id })
)

;; Check if user is the creator of a design
(define-read-only (is-creator (design-id uint) (user principal))
  (match (map-get? designs { design-id: design-id })
    design-record (is-eq (get creator design-record) user)
    false
  )
)

;; Get current design counter
(define-read-only (get-design-count)
  (var-get design-counter)
)

;; Verify design timestamp
(define-read-only (get-design-timestamp (design-id uint))
  (match (map-get? designs { design-id: design-id })
    design-record (ok (get timestamp design-record))
    ERR_NOT_FOUND
  )
)
