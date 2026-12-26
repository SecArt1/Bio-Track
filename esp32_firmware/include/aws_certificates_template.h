#ifndef AWS_CERTIFICATES_H
#define AWS_CERTIFICATES_H

// Copy this file to aws_certificates.h and paste in your own certificates.
// Never commit aws_certificates.h.

const char aws_root_ca_pem[] = R"KEY(
PASTE_AMAZON_ROOT_CA_1_HERE
)KEY";

const char certificate_pem_crt[] = R"KEY(
PASTE_DEVICE_CERTIFICATE_HERE
)KEY";

const char private_pem_key[] = R"KEY(
PASTE_DEVICE_PRIVATE_KEY_HERE
)KEY";

#endif
