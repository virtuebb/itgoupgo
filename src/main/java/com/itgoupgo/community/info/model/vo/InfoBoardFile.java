package com.itgoupgo.community.info.model.vo;

/**
 * 정보나눔 게시판 첨부 파일 VO (사용자 측)
 * - 기존 InfoFile.java와 분리하여 사용합니다.
 * - infoMapper.xml의 infoFileResultMap과 맵핑됩니다.
 */
public class InfoBoardFile {

    private int fileNo;         // INFO_FILE_NO (PK)
    private int infoNo;         // INFO_NO (FK)
    private String originName;  // ORIGIN_NAME
    private String changeName;  // CHANGE_NAME
    private String filePath;    // FILE_PATH
    private String uploadDate;  // FILE_UPLOAD_DATE
    private String deleteStatus;// INFO_FILE_DELETE_STATUS

    // 기본 생성자
    public InfoBoardFile() {}

    // Getter/Setter
    public int getFileNo() {
        return fileNo;
    }

    public void setFileNo(int fileNo) {
        this.fileNo = fileNo;
    }

    public int getInfoNo() {
        return infoNo;
    }

    public void setInfoNo(int infoNo) {
        this.infoNo = infoNo;
    }

    public String getOriginName() {
        return originName;
    }

    public void setOriginName(String originName) {
        this.originName = originName;
    }

    public String getChangeName() {
        return changeName;
    }

    public void setChangeName(String changeName) {
        this.changeName = changeName;
    }

    public String getFilePath() {
        return filePath;
    }

    public void setFilePath(String filePath) {
        this.filePath = filePath;
    }

    public String getUploadDate() {
        return uploadDate;
    }

    public void setUploadDate(String uploadDate) {
        this.uploadDate = uploadDate;
    }

    public String getDeleteStatus() {
        return deleteStatus;
    }

    public void setDeleteStatus(String deleteStatus) {
        this.deleteStatus = deleteStatus;
    }
    
    // toString()
    @Override
    public String toString() {
        return "InfoBoardFile [fileNo=" + fileNo + ", infoNo=" + infoNo + ", originName=" + originName
                + ", changeName=" + changeName + ", filePath=" + filePath + ", uploadDate=" + uploadDate + ", deleteStatus=" + deleteStatus + "]";
    }
}