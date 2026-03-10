Algorithm Sum_Distinct
Var A[100], B[100] : array of integer
    n, m, i, j, sum : integer
    found : boolean

Begin
    Read n
    For i ← 0 to n-1 do
        Read A[i]
    EndFor

    Read m
    For i ← 0 to m-1 do
        Read B[i]
    EndFor

    sum ← 0

    For i ← 0 to n-1 do
        found ← false
        For j ← 0 to m-1 do
            If A[i] = B[j] then
                found ← true
            EndIf
        EndFor

        If found = false then
            sum ← sum + A[i]
        EndIf
    EndFor

    For i ← 0 to m-1 do
        found ← false
        For j ← 0 to n-1 do
            If B[i] = A[j] then
                found ← true
            EndIf
        EndFor

        If found = false then
            sum ← sum + B[i]
        EndIf
    EndFor

    Write sum
End