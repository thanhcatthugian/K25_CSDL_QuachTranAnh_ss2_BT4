/*
	2 giải pháp thay thế cho số điện thoại:
		+ sử dụng kiểu varchar 
        + sử dụng kiểu char với limit là 15 ->
        số điện thoại sẽ không bị nhập quá dài so với quy định
	Đánh giá:
		varchar:
			+ kiểu dữ liệu này có thể giữ lại con số 0 ở đầu tuy nhiên, 
            phần dữ liệu sẽ rất dễ bị nhập quá quy định vì varchar có thể mở rộng
            độ dài của nó cho tương thích với độ dài dữ liệu được cung cấp
		char(hợp lý hơn):
			+ kiểu dữ liệu char khi đã được gắn độ dài cố định thì khi nhập liệu
			dữ liệu đưa vào cũng không bị nhập quá dài vì số điện thoại có độ dài 
            giới hạn được cung cấp là 15 ký tự với mỗi số
*/
create database ss2bai4;
use ss2bai4;
create table users(
id int primary key auto_increment,
userName varchar(80) not null,
phone char(15) not null unique,
email varchar(80) not null unique,
age int check(age > 0) not null
);

