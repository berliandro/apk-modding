import zipfile,sys,json
p,r=sys.argv[1],sys.argv[2]
z=zipfile.ZipFile(p)
bad=z.testzip()
print('ZIP testzip=', 'OK' if bad is None else 'BAD '+bad)
d=json.load(open(r))
print('RESULT success=',d['success'],'applied=',len(d['appliedPatches']),'failed=',d['failedPatches'],'steps=',d['stepResults'])
