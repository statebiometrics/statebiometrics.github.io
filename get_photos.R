# Downloads lab member photos from the old Google Site into images/people/.
# Run once in R from inside the website folder:  source("get_photos.R")
# Afterwards you can delete this file before uploading (it is harmless if uploaded).

dir.create("images/people", recursive = TRUE, showWarnings = FALSE)
photos <- c(
  poudel = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQer22PGrrg5JYIfXC2MHdfvgUWW5WcL0VPjH0Fs0Wig8GWBE_xdlhtgz0O1m9xJOYWgV2-Rg6YJzAHTISAueNiyW4scp5v9g6UYnCMAJIrfjKldwB8iLAfb_ccmE5l3j7a9Roq8GdC0rETlqjWgZiCxxXAc6qCNNXFYk9sMmg62orKzu8SDNcXs=w400",
  baskarla = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQfHeta2jNCvE5FRtuwVZmYF5YaodtwQm-7DFByMczMAVIC-p49xB9_OEZOvCOFAd3W_Czjax9QpOY8y7FMSOudks4jJTXIJ3_79VOwkJrTFJl9tOTPiu4M8bcAW38Ldp_32a3FpD0oBFDG33V44VHGGlnFvMkYy1lQgn4EkGp7KtrCe-WHIBUNkNLpLFBwZP_kZeURoHz7BjHpVup0VSTu5yQhSAlCKjw=w400",
  qadir = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQc6vwT9jI4L__9J3ozQt6WQXJb7Kj1XYjwIle7nOfCIbUy-fbk5bHOv3ZU-96GdYzBzRAtxWTUbdCvcDhrsuYH80wuGHhgh9MpZHe5sPqvBVDwdRg0XejrhRYL4IR47hdJCh5_2-eej2RZU2BHZP5bOE-LzTuNrCYhKX2TRTeglS3rwsORFRHoU=w400",
  dhungana = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQf8JrPS-uR48wwarTcWdil2a8zhE8rNNXX2L1YXc2aWaus8CwMeuNaGKi5hhddaOAieY47r2ewhj6cSoXhFh-izqEzYLq0kp7BiH3GQGXR8TroWEF_H-KvqhP6CdkSCr0LC0Ms4HY1XKEI7nGzv_zxHzERk5ReT2PvFHYYghJl3SZTyrNyh4lKpLwtsnVHzHRn38AfrqkHDzUypu0YKc4MdbRvfErHcZlDQ=w400",
  boccaleri = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQdxGfOj_gbNRkCuMGPxiSXewZ2SAJWUqWlmJpMGuGbQlYT1_YZ-4fLQZeQ-neuAPA1vHCbQCMOM9qexupR_tR_YyKrO4XakFToPTLc_dDe63IR__Kk1HV3kaqDg43R-1q_DGOeW5eTBNMk7eaq7TuOpv56fgKE1GW_Qa-4YQbZ6DuA5zkcef0_TQ5BWvicRZAPtplY6HiAvRdfSmpotl0_SUzRNgWgC34jb=w400",
  alegbeleye = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQd1-t9Xh8lw7bCx69t-768VR5_ZPlXMR9f7AIWD8QnHeNGo0wwYP_gtHHvD_ZbgEO-hHjS4lf-bCIf9LaYulyarJ8XZa3pn-PRJTX421TF8265XZt6cPTNiyP3dI5bGsrUtaHEkPJEii4y3vz0_dFhRbT4SX_7dXbq9mm4HUlazA_sOW1hrgxsizz46Muz5qzJfOnnoQFkYXSriHjLqJcxYNerJdPxhGQ=w400",
  tiwari = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQd53abLBHYcdsWSyGufkYmnxYKBYj9uCYwuJ6wbfg1SmKb75VzcxR-653ecpWkUFGFvzpDSOXtlx4bgF8M46yIvBhfDi1Jc5AS5glnCHsiHog25J8IZCz13A0GPvnIGhXZ9c2GvHYLfi45q0xg3xh_pDxwSv4mCYRdH_KNuJShE8czMFGGCPBoEc-d_UwnpGehVXVmoFqGr_R5eZprMcORL81kK_3UPC9B1=w400",
  rai = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQeWWoabJ0TPaHRYsNOE5Rdo8NHXnQEDtSqNPqAKr5Gr6mf7v_l2ACgHUWmrYVzP8Lsa1ZTKUS5GASTXLVJKAgFACmvtEbDWFcyFRf2yEeKrf4QpFRvHq1aZBEaFexoVF5jz1bzRC8CHl_Bk-AzAwPaNh78Az79iRN5d-uCvzb9U1ZjcNQEHhNoM=w400",
  subedi = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQeDHZPNhSgkBA05x31O6_wnJUwgh53JfaR4RLaqSkrIzX8D7INXfvUXUIX_wdGwGcEiPkirVQw0NP4pSkEred7beyBLH2oYXT1vQhcrgtsDR7_WaUOR01WW-N4yjTEwl1_fSKInyw13Z5etpuQcG3I-6zyfbvtiHn6_BNbD9oUWYoL5vWJVgTSvoMLrGOZ2pPyG7tjNtosblAMcILFzvSuSSisEd8E3-g=w400",
  dahal = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQez9GY3PcKHESNyI0RbbhCXpNOz96G5JhK3aDKyclero6ezfzVBXz138StreXbfXvFWmwlhFeZli824ygtNwdcPTUosPWmwjmmieQtzwUJb2ksfiWZ4uPE-r8OsxgMjun-TUXm__4Hbp19SIbEFAGiF1M_whTfK5OtuMQvpynVPua9lXLJWdMvx=w400",
  bankston = "https://lh7-us.googleusercontent.com/sitesv-images-rt/APXyLQfDt2JKsjbhTizFINxTdqq8aKwnNFrxnju4RecnaywzoBnXaFIskxIixeMlY2lV0jyUUDOkx9wxZbHBq50FXE09sF9fMpHvgZShHdEh0RDje1gLR6Ak1cl_N9SP2M0AvxtvQmAzOQk90uKp7d36Xx3Sm5mT5rSuDTDZ4Lq5ZlnQ1gHVauHQrSP6=w400"
)
for (nm in names(photos)) {
  dest <- file.path("images/people", paste0(nm, ".jpg"))
  ok <- tryCatch({ download.file(photos[[nm]], dest, mode = "wb", quiet = TRUE); TRUE },
                 error = function(e) FALSE)
  message(if (ok) "Saved " else "Could not download ", dest)
}
message("Done. Any photo that failed: right-click it on the old People page, Save image as, and use the name shown above.")
