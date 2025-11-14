\name{upload_using_rclone}
\alias{upload_using_rclone}
\title{
Upload a file using rclone
}
\description{
This function is for uploading a file resource using rclone.
}
\usage{
upload_using_rclone(file, remotename, bucketname)
}
\arguments{
  \item{file}{ The file to upload.}
  \item{remotename}{Should match a profile in the rclone config}
  \item{bucketname}{Name of the bucket to copy to on remote location.}
}
\details{
Uses the \href{https://rclone.org/}{Rclone Command Line Interface}
to copy a file to a remote location. Assumes rclone is properly
configured. The rclone config should be configured with the credentials
of a user who has permission to upload to the appropriate bucket.
}

\value{
\code{TRUE} on success. If the command fails, the function
will exit with an error. 
}
\author{Lori Kern}

\examples{
\dontrun{
upload_using_rclone("my/localfile/myfile.txt", "s3", "remote/directory/yourfile.txt")
# If this is successful, the file should be accessible at 
# rclone config s3: similar to http://s3.amazonaws.com/remote/directory/yourfile.txt
}
}
