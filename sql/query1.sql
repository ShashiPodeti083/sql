declare @input varchar(100) = 'a1b2c3d4xyz567';
declare @output varchar(100) = '';
declare @i int = 1;
declare @len int = len(@input);

while @i <= @len
begin
    if substring(@input, @i, 1) like '[0-9]'
        set @output = @output + substring(@input, @i, 1);
    set @i = @i + 1;
end

select @output AS ExtractedNumbers;